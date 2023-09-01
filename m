From: "eldritch-cookie" <eldritch-cookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcs: 4.8.0 -> 5.15.0
Date: Fri, 01 Sep 2023 20:10:28 +0000
Message-ID: <252772.c1703270177@nixpkgs.nixlore.dev>
In-Reply-To: <252772@nixpkgs.nixlore.dev>
References: <252772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252772#issuecomment-1703270177
X-GitHub-Login: eldritch-cookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok applied the fixes requested, for some reason it then was trying to run a non existent test suite so i added doCheck = false
