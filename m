From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchYarnDeps: support more url types
Date: Fri, 10 Dec 2021 13:32:30 +0000
Message-ID: <150029.rc766680205@nixpkgs.nixlore.dev>
In-Reply-To: <150029.rc766654736@nixpkgs.nixlore.dev>
References: <150029@nixpkgs.nixlore.dev> <150029.rc766654736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150029#discussion_r766680205
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/index.js b/pkgs/build-support/node/fetch-yarn-deps/index.js
> @@ -72,19 +73,34 @@ const downloadGit = async (fileName, url, rev) => {
>  	await exec('rm', [ '-rf', fileName + '.tmp', ])
>  }
>  
> +const isGitUrl = pattern => {
> +	// https://github.com/yarnpkg/yarn/blob/3119382885ea373d3c13d6a846de743eca8c914b/src/resolvers/exotics/git-resolver.js#L31

even better: https://github.com/yarnpkg/yarn/blob/3119382885ea373d3c13d6a846de743eca8c914b/src/resolvers/exotics/git-resolver.js#L15-L47
