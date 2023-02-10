From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice-documentserver: 7.2.2 -> 7.3.0
Date: Fri, 10 Feb 2023 09:00:12 +0000
Message-ID: <214025.c1425446562@nixpkgs.nixlore.dev>
In-Reply-To: <214025@nixpkgs.nixlore.dev>
References: <214025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214025#issuecomment-1425446562
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I noticed just a few minutes ago: there is "something wrong". ~~I am still inspecting it.~~

So, after some investigations:
There should not be any issue with the nginx reverse proxy config; also, the [nginx config files included in the deb package](https://github.com/ONLYOFFICE/CommunityServer/tree/master/build/install/deb/Files/nginx) do not seem to be altered.
