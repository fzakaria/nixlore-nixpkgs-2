From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwndbg: 2022.12.19 -> 2023.07.17
Date: Thu, 20 Jul 2023 15:08:04 +0000
Message-ID: <222046.c1644101209@nixpkgs.nixlore.dev>
In-Reply-To: <222046@nixpkgs.nixlore.dev>
References: <222046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222046#issuecomment-1644101209
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is missing `capstone==5.0.0.post1` in nixpkgs for now (required version used in pwndbg). Mic92 how to handle different version only for this python dependency? In nixpkgs we have right now capstone=4.0.2.

First we usually unpin those because they are a headache to work with and second we should try updating capstone. If that doesn't work we can use a local overwrite.
