From: "AngryAnt" <AngryAnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.async-tkinter-loop: init at 0.8.1
Date: Fri, 16 Jun 2023 07:29:38 +0000
Message-ID: <235802.c1594240367@nixpkgs.nixlore.dev>
In-Reply-To: <235802@nixpkgs.nixlore.dev>
References: <235802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235802#issuecomment-1594240367
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> guess
> 
> ```diff
>     pythonImportsCheck = [
> --    "async-tkinter-loop"
> ++    "async_tkinter_loop"
>     ];
> ```

Ah! Yes - I did try that before, but had misinterpreted the error message. I also added tkinter as nativeBuildInput dependency for the imports check hook.

I am quite confused why that dependency was needed for the import check, but not for actually using the package. Any idea what might be going on there?
