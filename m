From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: colima
Date: Thu, 16 Mar 2023 07:34:15 +0000
Message-ID: <221378.c1471450717@nixpkgs.nixlore.dev>
In-Reply-To: <221378@nixpkgs.nixlore.dev>
References: <221378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221378#issuecomment-1471450717
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@devusb Thanks for reporting. The `Test_extractZones` seems to be flaky.  I opened a pr to disable it so that the hydra build should succeed again.
