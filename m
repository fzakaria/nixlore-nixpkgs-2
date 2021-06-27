From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/periodic-merge: generalize from merge-staging
Date: Sun, 27 Jun 2021 22:27:06 +0000
Message-ID: <128300.rc659384434@nixpkgs.nixlore.dev>
In-Reply-To: <128300@nixpkgs.nixlore.dev>
References: <128300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128300#discussion_r659384434
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/periodic-merge.yml b/.github/workflows/periodic-merge.yml
> @@ -0,0 +1,49 @@
> [...]
> +        pairs:
> +          - from: master
> +            into: staging-next
> +          - from: staging-next
> +            into: staging
> +          - from: release-21.05
> +            into: staging-21.05-next
> +          - from: staging-21.05-next

```suggestion
            into: staging-next-21.05
          - from: staging-next-21.05
```
