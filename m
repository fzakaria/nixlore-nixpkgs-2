From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: unvendor sqlite
Date: Fri, 07 May 2021 14:28:37 +0000
Message-ID: <122019.r654519852@nixpkgs.nixlore.dev>
In-Reply-To: <122019@nixpkgs.nixlore.dev>
References: <122019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122019#pullrequestreview-654519852
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Slightly smaller output :tada: 

```
before
nix path-info -shf. audacity
/nix/store/0156a23290wx9zzn3zmabqf05fpsjjn3-audacity-3.0.2        49.9M

after
nix path-info -shf. audacity
/nix/store/08nvxb7k24vf6pg5zmhw8876khqqrzwb-audacity-3.0.2        48.8M
```

Reviewed-by: lheckemann <lheckemann@users.noreply.github.com>
