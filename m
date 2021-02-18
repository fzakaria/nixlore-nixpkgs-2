From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-compute-config: Reintroduce fetch-ssh-keys
Date: Thu, 18 Feb 2021 21:42:54 +0000
Message-ID: <110784.c781653632@nixpkgs.nixlore.dev>
In-Reply-To: <110784@nixpkgs.nixlore.dev>
References: <110784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110784#issuecomment-781653632
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anything pending in this PR ? I'd like to use it once merged to generate some images for Google cloud.
> Btw I assume backporting to 20.09 wouldn't be an issue ?

This looks fine from an overview, and assuming @talyz sufficiently test this on Google Cloud, this is probably fine to merge.

I quickly wondered if we could add coverage for this in the google-oslogin test (and by this make it a more generic google metadata server test), but considering this is not in a module, but just in the profile directly, we can't easily add it there without pulling in other unwanted stuff.

So I'd say if you want to merge this, we can, but we have no way of ensuring it keeps working as long as there is no test ;-)
