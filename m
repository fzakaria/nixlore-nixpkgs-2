From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: fix getting a location if the computer has no wifi
Date: Fri, 21 May 2021 15:17:24 +0000
Message-ID: <123593.c846026685@nixpkgs.nixlore.dev>
In-Reply-To: <123593@nixpkgs.nixlore.dev>
References: <123593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123593#issuecomment-846026685
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the issue, [reverting the commits causes issues as well](https://gitlab.freedesktop.org/geoclue/geoclue/-/issues/142#note_743278). Would not it be better to disable the wifi module using `services.geoclue2.enableWifi = false` NixOS option?
