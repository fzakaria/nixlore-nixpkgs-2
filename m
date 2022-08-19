From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tasktimer: init at 1.9.4
Date: Fri, 19 Aug 2022 04:19:08 +0000
Message-ID: <157912.c1220232314@nixpkgs.nixlore.dev>
In-Reply-To: <157912@nixpkgs.nixlore.dev>
References: <157912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157912#issuecomment-1220232314
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `meta` is missing the `platforms` attribute.

Sorry, I messed up, now I checked that if not set it will be set by default by `buildGoModule`, so you can remove it unless there is a reason to specify custom platforms.
