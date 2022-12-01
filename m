From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vivado: init at 2017.2
Date: Thu, 01 Dec 2022 23:21:39 +0000
Message-ID: <93436.c1334572852@nixpkgs.nixlore.dev>
In-Reply-To: <93436@nixpkgs.nixlore.dev>
References: <93436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93436#issuecomment-1334572852
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something we might want to consider is the installed modules are currently not configurable. It might be better to allow these to be easily overridden. I don't know what happens with the installation when modules that are not supported by the free edition are selected. But, for instance, some Kintex-7 devices are available in the free edition and these are not currently installed.
