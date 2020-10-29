From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-loki: 1.6.1 -> 2.0.0
Date: Thu, 29 Oct 2020 10:37:50 +0000
Message-ID: <101986.c718624422@nixpkgs.nixlore.dev>
In-Reply-To: <101986@nixpkgs.nixlore.dev>
References: <101986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101986#issuecomment-718624422
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we just disable the tests on Darwin? I don't want to block this update nor break darwin with updates.

You could just retry building this without sandboxing, as @marsam indicated this could be the culprit.
