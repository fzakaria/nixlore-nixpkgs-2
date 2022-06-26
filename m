From: "cbourjau" <cbourjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update cli11 and micromamba
Date: Sun, 26 Jun 2022 16:31:39 +0000
Message-ID: <178807.c1166580946@nixpkgs.nixlore.dev>
In-Reply-To: <178807@nixpkgs.nixlore.dev>
References: <178807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178807#issuecomment-1166580946
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `nixpkgs-fmt` on the two files which re-formatted the inputs. Furthermore, I moved the test-dependency of cli11 into the `checkInputs` which seems to be the right place for that? Lastly, everything is tidied up in two commits. Good to go @mausch ?
