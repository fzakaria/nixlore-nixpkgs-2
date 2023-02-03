From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stork: 1.5.0 -> 1.6.0
Date: Fri, 03 Feb 2023 07:56:25 +0000
Message-ID: <214313.c1415272116@nixpkgs.nixlore.dev>
In-Reply-To: <214313@nixpkgs.nixlore.dev>
References: <214313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214313#issuecomment-1415272116
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm getting a weird build error for some reason.
> 
> ```
>        last 10 log lines:
>        > ', stork-cli/src/pretty_print_search_results.rs:92:9
>        > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
>        >
>        >
>        > failures:
>        >     pretty_print_search_results::tests::display_pretty_search_results_given_output
>        >
>        > test result: FAILED. 2 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
>        >
>        > error: test failed, to rerun pass `-p stork-search --bin stork`
> ```

jameslittle230/stork#338

Maybe skip this test and see if the binary works?
