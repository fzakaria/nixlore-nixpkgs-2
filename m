From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: allow overriding extra R and Python packages
Date: Sun, 22 Jan 2023 16:58:13 +0000
Message-ID: <211941.c1399542586@nixpkgs.nixlore.dev>
In-Reply-To: <211941@nixpkgs.nixlore.dev>
References: <211941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211941#issuecomment-1399542586
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I want to execute render the [first R example](https://quarto.org/docs/computations/r.html) from the documentation, I need to have the `ggplot2` package available to R, which is not available by default.
> 
> If I install in my environment an R package with `ggplot2` installed, quarto won't use that, since the `QUARTO_R` set in the wrapper takes priority. I think it is the same with Python

I see, that would it make less hacky to add additional packages. Well know I see the usage, thank you.
