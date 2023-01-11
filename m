From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2: apply security patches
Date: Wed, 11 Jan 2023 15:49:00 +0000
Message-ID: <208614.c1378997900@nixpkgs.nixlore.dev>
In-Reply-To: <208614@nixpkgs.nixlore.dev>
References: <208614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208614#issuecomment-1378997900
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: the patch download failures were some kind of limiting (rate limiting / concurrent connection limiting? :shrug: ) (thanks Lily Foster on Matrix for the idea). After making ofborg rebuild it a few times, we finally got enough to continue. The only failure on x86 now is the grub1 test (which, as mentioned above, is also failing on master).
