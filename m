From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grocy, limesurvey: mark as broken due to lack of PHP 8.1 compatibility
Date: Tue, 16 May 2023 17:50:33 +0000
Message-ID: <232276.c1550112692@nixpkgs.nixlore.dev>
In-Reply-To: <232276@nixpkgs.nixlore.dev>
References: <232276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232276#issuecomment-1550112692
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving this to draft until 23.05 branch-off, this is a breaking change. They will be considered insecure due to their usage of OpenSSL 1.1. We might be able to bump them to PHP 8.1 during the release cycle if new versions are released.
