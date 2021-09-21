From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide NSS modules globally, make nscd unnecessary
Date: Tue, 21 Sep 2021 13:48:47 +0000
Message-ID: <138178.c924008081@nixpkgs.nixlore.dev>
In-Reply-To: <138178@nixpkgs.nixlore.dev>
References: <138178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138178#issuecomment-924008081
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated this to patch glibc to look inside `/run/nss-modules`, and confirmed the `avahi` and `google-oslogin` tests still work.

This is ready to review.
