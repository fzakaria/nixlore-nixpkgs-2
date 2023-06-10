From: "scaredmushroom" <scaredmushroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zammad: fix path to sendmail
Date: Sat, 10 Jun 2023 17:21:07 +0000
Message-ID: <237025.c1585743942@nixpkgs.nixlore.dev>
In-Reply-To: <237025@nixpkgs.nixlore.dev>
References: <237025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237025#issuecomment-1585743942
X-GitHub-Login: scaredmushroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change is tested and works. This fixes the issue that the application is unable to send mail via local MTA due to it depending on the hardcoded path /usr/sbin/sendmail.
