From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update Electron
Date: Tue, 27 Jul 2021 11:33:39 +0000
Message-ID: <131642.c887437006@nixpkgs.nixlore.dev>
In-Reply-To: <131642@nixpkgs.nixlore.dev>
References: <131642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131642#issuecomment-887437006
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that this could be a security update, but Electron will not tell us because it is always supposed to be kept up to date. We should keep the label in case someone wants to port the update to stable.
