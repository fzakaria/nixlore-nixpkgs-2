From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sage does not build anymore
Date: Fri, 20 Jan 2023 05:56:57 +0000
Message-ID: <211696.c1397953772@nixpkgs.nixlore.dev>
In-Reply-To: <211696@nixpkgs.nixlore.dev>
References: <211696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211696#issuecomment-1397953772
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report! This should have been fixed by #211390, but some Sage tests fail intermittently once in a while and one of those tests, interfaces/expect.py, failed during the last build attempt (https://hydra.nixos.org/log/fvawkwb4mjp7q4c4c5pfbxmi3jjh17wm-sage-tests-9.7.drv). This particular test has been made robust in Sage 9.8, so I will take this opportunity to backport the fix.
