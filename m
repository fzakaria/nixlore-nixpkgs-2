From: "critbase" <critbase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam/fhsenv: reorder and fix VK_ICD_FILENAMES
Date: Thu, 10 Jun 2021 17:05:56 +0000
Message-ID: <126435.c858794478@nixpkgs.nixlore.dev>
In-Reply-To: <126435@nixpkgs.nixlore.dev>
References: <126435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126435#issuecomment-858794478
X-GitHub-Login: critbase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A weird side effect I just noticed when trying to play Hades (one of the only Vulkan-native games i own), it seems to use my nvidia gpu regardless of the nvidia prime environment variables (running on an optimus laptop).
I can't tell if this is an issue due to my hardware or the environment variable, but it's not an issue (since generally if a game uses vulkan, i'd want to run it with my discrete gpu), just a quirk to be aware of.
