From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-ndi does not build
Date: Sat, 04 Mar 2023 22:41:10 +0000
Message-ID: <219578.c1454910106@nixpkgs.nixlore.dev>
In-Reply-To: <219578@nixpkgs.nixlore.dev>
References: <219578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219578#issuecomment-1454910106
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, the workaround that you gave works fine, thank you for that.

Good to hear!

Just to double check, did you download the file manually and add it to the nix store like that error is saying? (just double checking, sorry for the silly question)

I think the NDI library derivation could use some improvements around pulling it for the user rather than having them do it themselves. Thats what the snippet I included above does.
