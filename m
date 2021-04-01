From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.nsd.keys` is broken
Date: Thu, 01 Apr 2021 12:54:38 +0000
Message-ID: <118140.c811887062@nixpkgs.nixlore.dev>
In-Reply-To: <118140@nixpkgs.nixlore.dev>
References: <118140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118140#issuecomment-811887062
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @davidtwco,

Thanks, for the bug report. This one however is not an easy one to fix. Maybe it can create dummy files in the build env before the check takes place. If this does not work however, we can only disable the check if an external file might be used somewhere. I will look into it, but this might take some time.
