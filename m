From: "evan-goode" <evan-goode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] processing: 3 -> 4
Date: Thu, 27 Jan 2022 06:44:04 +0000
Message-ID: <145778.c1022896617@nixpkgs.nixlore.dev>
In-Reply-To: <145778@nixpkgs.nixlore.dev>
References: <145778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145778#issuecomment-1022896617
X-GitHub-Login: evan-goode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Processing 4.0 beta 4 is out: https://github.com/processing/processing4/releases. They've stopped including JavaFX with it, so I don't think we need to worry about that any more, and they're now using JDK 17.

I took a stab at updating this PR for 4.0b4: https://github.com/evan-goode/nixpkgs/commit/c9ccd15360850a9c158c1176a8adefdae5c192bb.
