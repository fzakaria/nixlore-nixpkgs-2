From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] streamlink: 1.5.0 -> 2.0.0, streamlink-twitch-gui-bin: 1.10.0 -> 1.11.0
Date: Mon, 04 Jan 2021 09:29:15 +0000
Message-ID: <108370.r560884017@nixpkgs.nixlore.dev>
In-Reply-To: <108370@nixpkgs.nixlore.dev>
References: <108370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108370#pullrequestreview-560884017
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- [x] builds on NixOS unstable
```
2 packages built:
streamlink streamlink-twitch-gui-bin
```
- [x] binary work in so far that `--help` section is output
- [ ] `streamlink-twitch-gui-bin` will require an update, the program starts but no streams can be watched, since the older release seems to use one of the removed arguments.
