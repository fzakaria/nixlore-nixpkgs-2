From: "colinramsay" <colinramsay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.neovim.configure doesn't work
Date: Mon, 18 Oct 2021 10:54:18 +0000
Message-ID: <141982.c945645744@nixpkgs.nixlore.dev>
In-Reply-To: <141982@nixpkgs.nixlore.dev>
References: <141982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141982#issuecomment-945645744
X-GitHub-Login: colinramsay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this same issue but I don't use neovim. It seems to be a problem with building tracker.

```
Tracker:ERROR:../tests/libtracker-sparql/tracker-resource-test.c:61:test_resource_get_set_simple: 'tracker_resource_get_first_double (resource, "http://example.com/1") == 0.6' should be TRUE
```
