From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stale-bot: Make its message more instructive
Date: Sat, 04 Jul 2020 15:24:30 +0000
Message-ID: <92254.c653778899@nixpkgs.nixlore.dev>
In-Reply-To: <92254@nixpkgs.nixlore.dev>
References: <92254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92254#issuecomment-653778899
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I hope it's possible to configure a different message for PRs vs issues

The stale bot[ _does_ appear to support separate messages (see the end of the first code block in this section)](https://github.com/probot/stale#usage) (or any other setting) for PRs and issues. Unless this example is lying? It'd look something like:

```yaml
pulls:
  markComment: |
    PR comment...

issues:
  markComment: |
    issue comment...
```
