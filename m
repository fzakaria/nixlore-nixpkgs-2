From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Mesa spring cleaning
Date: Sat, 28 Jan 2023 15:49:51 +0000
Message-ID: <213158.c1407426296@nixpkgs.nixlore.dev>
In-Reply-To: <213158@nixpkgs.nixlore.dev>
References: <213158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213158#issuecomment-1407426296
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Size diff against master for x86_64-linux `.drivers`: +11M, +61M for the whole closure.  One day we might want to split them up and select what's needed based on the NixOS option.  But certainly not for this `staging-next`.
