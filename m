From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] replace mkYarnModules with yarnSetupHook
Date: Tue, 09 Nov 2021 11:45:24 +0000
Message-ID: <145004.c964074286@nixpkgs.nixlore.dev>
In-Reply-To: <145004@nixpkgs.nixlore.dev>
References: <145004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145004#issuecomment-964074286
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have rebased for the plausible update.

The evaluation failures are expected since I haven't converted everything away from mkYarnModules yet.

For plausible and other packages that have package-lock.json in src I would like to create an npm version of fetchYarnDeps and yarnSetupHook at some point, but until then `yarn import; yarn` to convert package-lock.json to yarn.lock in the update script seems to work well.
