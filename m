From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] promtail: restore journald support
Date: Thu, 13 Apr 2023 12:10:01 +0000
Message-ID: <225996.c1506856258@nixpkgs.nixlore.dev>
In-Reply-To: <225996@nixpkgs.nixlore.dev>
References: <225996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225996#issuecomment-1506856258
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's even covered in the upgrade notes https://github.com/grafana/loki/blob/release-2.8.x/docs/sources/upgrading/_index.md#the-go-build-tag-promtail_journal_enabled-was-introduced

Sorry for not reading them before merging, I'm going through them now.

Edit: didn't see anything else in there, I think.

On a side-note, upstream apparently also managed to do this https://github.com/grafana/loki/issues/9060
