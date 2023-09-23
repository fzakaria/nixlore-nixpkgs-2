From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffoscope broken by coreboot-utils 4.21 upgrade
Date: Sat, 23 Sep 2023 21:42:46 +0000
Message-ID: <256896.c1732415410@nixpkgs.nixlore.dev>
In-Reply-To: <256896@nixpkgs.nixlore.dev>
References: <256896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256896#issuecomment-1732415410
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless someone is confident that this is a coreboot-utils bug (either by diagnosing it themselves or by getting upstream to acknowledge it as a bug), I'd suggest 1. skipping the test in nixpkgs diffoscope to unbreak the build; 2. filing a bug with upstream diffoscope to let them know of that breakage with the new coreboot-utils version.

Any other thoughts?
