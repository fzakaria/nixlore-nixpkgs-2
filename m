From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kicad: 5.1.9 -> 5.1.10; plus bunch of cleanup
Date: Sun, 25 Apr 2021 07:50:01 +0000
Message-ID: <119986.c826276656@nixpkgs.nixlore.dev>
In-Reply-To: <119986@nixpkgs.nixlore.dev>
References: <119986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119986#issuecomment-826276656
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changed sanitize option to sanitizeAddress and sanitizeThreads
added an assert because there's a compiler error noting they're mutually exclusive

linked through /share/metainfo, which is new, not bothering with an `if (!stable)` because it just results in an empty directory on the stable package

additionally, apparently kicad 5.1.10 was tagged 2 days ago
the i18n library is still missing that tag
otherwise i'd include it here
this shouldn't block merging
