From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sophus: init at 1.22.10
Date: Sat, 06 May 2023 13:25:32 +0000
Message-ID: <229391.c1537142189@nixpkgs.nixlore.dev>
In-Reply-To: <229391@nixpkgs.nixlore.dev>
References: <229391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229391#issuecomment-1537142189
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shoot, you're right, thank you for catching this! It's something between `fmt` and `Sophus` in a `Sophus` test, but I didn't see a fix after a quick look. Will revisit adding this to `nixpkgs` in the future.
