From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: fix build for linux-headers-5.17
Date: Sun, 08 May 2022 17:27:53 +0000
Message-ID: <165413.c1120457140@nixpkgs.nixlore.dev>
In-Reply-To: <165413@nixpkgs.nixlore.dev>
References: <165413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165413#issuecomment-1120457140
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`linux-headers` update is sensitive to breakages and might need a rollback. My intent was to change one thing at a time.

Otherwise I think it's reasonable to update `audit` separately. Do you want to give it a try?
