From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts/haskell/hydra-report.hs: init
Date: Sat, 08 May 2021 14:55:53 +0000
Message-ID: <121713.rc628760229@nixpkgs.nixlore.dev>
In-Reply-To: <121713.rc628754861@nixpkgs.nixlore.dev>
References: <121713@nixpkgs.nixlore.dev> <121713.rc628754861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121713#discussion_r628760229
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/hydra-report.hs b/maintainers/scripts/haskell/hydra-report.hs
> @@ -0,0 +1,313 @@
> [...]
> +reportFileName :: IO FilePath
> +reportFileName = getXdgDirectory XdgCache "haskell-updates-build-report.json"
> +
> +showT :: Show a => a -> Text
> +showT = Text.pack . show
> +
> +getBuildReports :: IO ()
> +getBuildReports = runReq defaultHttpConfig $ do

Oh, I didn‘t know that endpoint.
