From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: module init
Date: Tue, 07 Mar 2023 12:36:58 +0000
Message-ID: <219906.c1458099258@nixpkgs.nixlore.dev>
In-Reply-To: <219906@nixpkgs.nixlore.dev>
References: <219906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219906#issuecomment-1458099258
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

insecure services are totally allowed today, and some things need to be insecure by the rules systemd-analyze uses (which is why we can't really have a CI check for that either). security is a process, and service security is very much dependent on what the service does. that's why we do reviews, nothing is ever as simple as turning a magical "make this thing safe" switch on :)
