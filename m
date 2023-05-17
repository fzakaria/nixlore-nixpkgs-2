From: "n0emis" <n0emis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zammad: 5.1.1 -> 5.4.1
Date: Wed, 17 May 2023 14:08:06 +0000
Message-ID: <231512.c1551467104@nixpkgs.nixlore.dev>
In-Reply-To: <231512@nixpkgs.nixlore.dev>
References: <231512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231512#issuecomment-1551467104
X-GitHub-Login: n0emis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I figured the issue out: the file `public/assets/.sprockets-manifest-{hash}.json` was not deleted, which was the reason zammad tried to load old assets
