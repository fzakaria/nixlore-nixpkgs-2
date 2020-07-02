From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-zstandard fails to install
Date: Thu, 02 Jul 2020 19:41:57 +0000
Message-ID: <92075.c653189022@nixpkgs.nixlore.dev>
In-Reply-To: <92075@nixpkgs.nixlore.dev>
References: <92075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92075#issuecomment-653189022
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My solution was to just remove the zstd input completely. It builds and the tests run without a problem. I couldn't work out why it was there in the first place.

I agree that upstream needs to fix it though. I can file a bug and see what happens. Thank you for the prompt response.
