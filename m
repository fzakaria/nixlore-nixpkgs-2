From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: support fscrypt login protectors
Date: Fri, 11 Nov 2022 14:40:27 +0000
Message-ID: <199587.c1311774367@nixpkgs.nixlore.dev>
In-Reply-To: <199587@nixpkgs.nixlore.dev>
References: <199587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199587#issuecomment-1311774367
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz Thanks for catching that. I seem to have botched the rebase of this quite badly. The fscrypt service for checking the login password went missing as well. While at it I also made it optional as well as added some better docs. The test now passes again.
