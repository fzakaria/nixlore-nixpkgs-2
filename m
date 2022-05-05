From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bdfresize: init at 1.5
Date: Thu, 05 May 2022 04:42:38 +0000
Message-ID: <114156.c1118156685@nixpkgs.nixlore.dev>
In-Reply-To: <114156@nixpkgs.nixlore.dev>
References: <114156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114156#issuecomment-1118156685
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider fetchpatch'ing the equivalent patch from Debian?
https://sources.debian.org/patches/bdfresize/1.5-12/

Haven't checked the man page, but that patch might be good to grab as well.

Iirc getting permalinks for these isn't always easy (or maybe that's not an issue anymore? IIRC it's due to the version being in the URL, I think they have another system that serves these more permanently...), so look how it's down elsewhere in-tree :).  While realistically it'll likely end up cached by us it's important that things stay live when possible.  I tried looking into this but on my phone and gah.  No worries.  Personally I'm fine either way, I kinda like just having small patches local but that's not generally preferred :innocent:.

Thanks for submitting this, curious what font/resizing you got in mind! Anyway, hope this helps!

Moving off fetchTarball is more important! :)
