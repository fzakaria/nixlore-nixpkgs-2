From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] junit: remove (broken since 2015)
Date: Mon, 02 Nov 2020 10:20:13 +0000
Message-ID: <102423.c720379049@nixpkgs.nixlore.dev>
In-Reply-To: <102423@nixpkgs.nixlore.dev>
References: <102423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102423#issuecomment-720379049
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically it's not uncommon to package libraries like junit as system package. All big vendors are doing so (e.g. Ubuntu https://packages.ubuntu.com/search?keywords=junit&searchon=names&suite=focal&section=all).

In theory you could use junit as standalone application. But I guess that use case is rather uncommon.
