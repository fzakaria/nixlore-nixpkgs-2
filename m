From: "babbaj" <babbaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam/fhsenv: reorder and fix VK_ICD_FILENAMES
Date: Thu, 19 Aug 2021 05:38:08 +0000
Message-ID: <126435.c901625357@nixpkgs.nixlore.dev>
In-Reply-To: <126435@nixpkgs.nixlore.dev>
References: <126435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126435#issuecomment-901625357
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pr fixes the problem I have where for some reason my nvidia icd files aren't present in /usr/share/vulkan/icd.d at all which causes some games to not work at all
