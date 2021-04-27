From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solr: 8.6.3 -> 8.9.0
Date: Tue, 27 Apr 2021 11:07:05 +0000
Message-ID: <120556.c827523280@nixpkgs.nixlore.dev>
In-Reply-To: <120556@nixpkgs.nixlore.dev>
References: <120556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120556#issuecomment-827523280
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a bit strange because the managed-schema file created for the films collection by Solr is assigned `0444` permission. If you just chmod the file with `0644` the test passes perfectly.
I'm not exactly sure what's going on here, I will try to dig further. It might be something obvious to someone used to work with Solr.
