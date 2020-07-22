From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Wed, 22 Jul 2020 23:28:35 +0000
Message-ID: <93465.c662747511@nixpkgs.nixlore.dev>
In-Reply-To: <93465@nixpkgs.nixlore.dev>
References: <93465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93465#issuecomment-662747511
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I gathered, Mozillians seem to recommend sticking with the "LTS" version of NSS for Firefox ESR, so we might as well use that for LibreOffice. Then again, support for Firefox 68 ESR will be dropped upstream soon enough (we probably shouldn't include it in 20.09), by which point 78 will be the new ESR, which requires NSS 3.53. Has anyone tried LibreOffice with that version? We skipped that because of the build system change, but 3.53.x should probably replace 3.44.x.
