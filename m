From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] home-assistant: 2021.11.0 -> 2021.11.2
Date: Wed, 10 Nov 2021 19:19:08 +0000
Message-ID: <144801.c965662761@nixpkgs.nixlore.dev>
In-Reply-To: <144801@nixpkgs.nixlore.dev>
References: <144801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144801#issuecomment-965662761
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff Can you check why total_connect tests are failing in home-assistant?

144 times `E   AttributeError: type object 'TotalConnectClient' has no attribute 'SUCCESS'`
