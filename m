From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadered: init at 1.4.1
Date: Wed, 14 Oct 2020 06:34:32 +0000
Message-ID: <100140.c708191505@nixpkgs.nixlore.dev>
In-Reply-To: <100140@nixpkgs.nixlore.dev>
References: <100140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100140#issuecomment-708191505
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now I get
> 
> ```
> terminate called after throwing an instance of 'std::filesystem::__cxx11::filesystem_error'
>   what():  filesystem error: cannot create directory: Read-only file system [./temp/]
> ```

This is a problem in shadered https://github.com/dfranx/SHADERed/issues/135
