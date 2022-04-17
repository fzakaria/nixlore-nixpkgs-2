From: "AnatolyPopov" <AnatolyPopov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Jetbrains update script fixes
Date: Sun, 17 Apr 2022 14:40:42 +0000
Message-ID: <167862.c1100892555@nixpkgs.nixlore.dev>
In-Reply-To: <167862@nixpkgs.nixlore.dev>
References: <167862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167862#issuecomment-1100892555
X-GitHub-Login: AnatolyPopov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@steinybot I'm just changing the update channel for the package I want to EAP, for example
`"update-channel": "IntelliJ IDEA EAP"`
And after that I'm using update script as before but it updates the version to EAP. 

I'll take a look into your PR a bit later. I was thibnking about something similar(e.g. better support for EAP) but then decided that most of the people anyways will use release versions and support of different update channels is enough.
