From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman run doesn't work under user account
Date: Fri, 17 Sep 2021 12:16:49 +0000
Message-ID: <138266.c921751301@nixpkgs.nixlore.dev>
In-Reply-To: <138266@nixpkgs.nixlore.dev>
References: <138266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138266#issuecomment-921751301
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you check `/etc/subuid` & `/etc/subgid`? These should have been created with appropriate ranges.
