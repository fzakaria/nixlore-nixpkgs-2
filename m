From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: 5.9.6 -> 5.9.10
Date: Sun, 22 Nov 2020 22:29:34 +0000
Message-ID: <104373.c731857791@nixpkgs.nixlore.dev>
In-Reply-To: <104373@nixpkgs.nixlore.dev>
References: <104373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104373#issuecomment-731857791
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu Thanks, but I didn't explain myself properly. I have cachix configured properly and am using it to sucessfully share other binaries between my desktop and laptop. The question is more about what is it that you upload to cachix, i.e. usually I just do `cachix push <repo_name> <binary_name>`, but with a kernel I don't have any executable that I can reference. What I did was `find /nix/store -iname "*linux*5.9.10*" -type d | xargs cachix push <repo_name>`. Some stuff was indeed uploaded to cachix but it didn't seem to be picked up by my laptop, presumably because I uploaded the wrong thing.
