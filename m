From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt{5,6}: disable QML disk cache by default
Date: Tue, 01 Nov 2022 14:59:13 +0000
Message-ID: <197010.r1163488959@nixpkgs.nixlore.dev>
In-Reply-To: <197010@nixpkgs.nixlore.dev>
References: <197010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197010#pullrequestreview-1163488959
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This seems reasonable to me. In principle, we could come up with a better key for the cache, but it would be very complicated because it may depend on some things in the system environment that may vary without warning, such as graphics drivers.

Reviewed-by: ttuegel <ttuegel@users.noreply.github.com>
