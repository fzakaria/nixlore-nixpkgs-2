From: "johanjanssens" <johanjanssens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.openswoole: init at 4.11.1
Date: Sun, 10 Apr 2022 21:56:49 +0000
Message-ID: <168149.rc846848386@nixpkgs.nixlore.dev>
In-Reply-To: <168149.rc846800159@nixpkgs.nixlore.dev>
References: <168149@nixpkgs.nixlore.dev> <168149.rc846800159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168149#discussion_r846848386
X-GitHub-Login: johanjanssens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/openswoole b/pkgs/development/php-packages/openswoole
> @@ -0,0 +1,23 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Coroutine-based concurrency library and high performance programmatic server for PHP";
> +    longDescription = "Open Swoole allows you to build high-performance, async multi-tasking webservices and applications using an easy to use Coroutine API.\nOpen Swoole is a complete async solution that has built-in support for async programming via coroutines.\nIt offers a range of multi-threaded I/O modules (HTTP Server, WebSockets, TaskWorkers, Process Pools) out of the box and support for popular PHP clients like PDO for MySQL, and CURL.\nYou can use the sync or async, Coroutine API to write whole applications or create thousands of light weight Coroutines within one Linux process.";
> +    homepage = "https://www.openswoole.com/";
> +    license = licenses.asl20;
> +    maintainers = teams.php.members;
> +    changelog = "https://pecl.php.net/package/openswoole/${version}";

Sorry about that, should be done now.
