From: "ADKaster" <ADKaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ladybird: add UCD and CLDR
Date: Thu, 02 Feb 2023 12:30:23 +0000
Message-ID: <212792.c1413664885@nixpkgs.nixlore.dev>
In-Reply-To: <212792@nixpkgs.nixlore.dev>
References: <212792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212792#issuecomment-1413664885
X-GitHub-Login: ADKaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another note, in <https://github.com/SerenityOS/serenity/commit/2334b4cebdcce1104d85afa75315c2721cc2df83>  we made it so that passing ``-DSERENITY_CACHE_DIR=/some/path`` makes it not as necessary to specify the path for UCD, CLDR, and TZDB downloaded artifacts directly.
