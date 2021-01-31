From: "equirosa" <equirosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] legendary-gl: 0.20.1 -> 0.20.6
Date: Sun, 31 Jan 2021 02:00:32 +0000
Message-ID: <110823.c770312298@nixpkgs.nixlore.dev>
In-Reply-To: <110823@nixpkgs.nixlore.dev>
References: <110823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110823#issuecomment-770312298
X-GitHub-Login: equirosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On January 30, 2021 8:17:16 PM UTC, Wanja Chresta <notifications@github.com> wrote:
>@wchresta requested changes on this pull request.
>
>
>
>>    };
>
>   propagatedBuildInputs = [ requests ];
>
>   disabled = pythonOlder "3.8";
>
>+  doCheck = false;
>
>Even though legendary-gl does not define any tests, I would still prefer to leave doCheck as-is. For now, it doesn't make a difference, and if they ever add tests in the future, we're already in the right place.
>
>Otherwise LGTM!
>
>>
>+  doCheck = false;
>
>```suggestion
>```
>

Very well! I'll change it in a bit. 😊
