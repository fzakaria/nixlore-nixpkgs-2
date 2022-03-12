From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 0.60.3 -> 0.61.2
Date: Sat, 12 Mar 2022 14:22:25 +0000
Message-ID: <154833.c1065891924@nixpkgs.nixlore.dev>
In-Reply-To: <154833@nixpkgs.nixlore.dev>
References: <154833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154833#issuecomment-1065891924
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

polkit is still broken:

```
actions/meson.build:3:5: ERROR: Function does not take positional arguments.
```

Needs: https://gitlab.freedesktop.org/polkit/polkit/-/merge_requests/99
