From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsyslog: remove ? null from inputs, delete unused patch
Date: Tue, 23 Aug 2022 09:29:09 +0000
Message-ID: <187873.c1223807400@nixpkgs.nixlore.dev>
In-Reply-To: <187873@nixpkgs.nixlore.dev>
References: <187873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187873#issuecomment-1223807400
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wish we didn't have packages with so many options at all because they bit rot over time. For example overwriting curl to null did not work because 2 features where not being disabled and no one noticed because we don't test this and it wouldn't be worth it to have rsyslog variants for every option.
