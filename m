From: "BenediktBroich" <BenediktBroich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twitch-cli: init at 1.1.19
Date: Fri, 16 Jun 2023 22:00:34 +0000
Message-ID: <238152.rc1232829007@nixpkgs.nixlore.dev>
In-Reply-To: <238152.rc1232824248@nixpkgs.nixlore.dev>
References: <238152@nixpkgs.nixlore.dev> <238152.rc1232824248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238152#discussion_r1232829007
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/twitch-cli/default.nix b/pkgs/development/tools/twitch-cli/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "twitch-cli";
> +    rev = "v${version}";
> +    hash = "sha256-osR7+oQ0QBIk/OrMb4Txhb31zELi+eoM47GsWgF/PAg=";
> +  };
> +
> +  vendorHash = "sha256-OhcRMXY8s+XciF+gV3cZ8fxtzo9+I76tBPZ0xG8ddHU=";
> +
> +  doCheck = false;

```
=== RUN   TestApiRequest
    test_setup.go:17: 
                Error Trace:    test_setup.go:17
                                                        api_request_test.go:15
                Error:          Expected nil, but got: &fs.PathError{Op:"mkdir", Path:"/homeless-shelter", Err:0xd}
                Test:           TestApiRequest
Error reading body: Get "potato": unsupported protocol scheme ""--- FAIL: TestApiRequest (0.00s)
=== RUN   TestNewRequest
    test_setup.go:17: 
                Error Trace:    test_setup.go:17
                                                        api_test.go:23
                Error:          Expected nil, but got: &fs.PathError{Op:"mkdir", Path:"/homeless-shelter", Err:0xd}
                Test:           TestNewRequest
{
  "data": []
}
{"data":[]}
{"data":[],"pagination":{"cursor":"test"}}
Endpoint responded with status 204
{"data":[]}
--- FAIL: TestNewRequest (0.00s)
=== RUN   TestValidOptions
    test_setup.go:17: 
                Error Trace:    test_setup.go:17
                                                        api_test.go:73
                Error:          Expected nil, but got: &fs.PathError{Op:"mkdir", Path:"/homeless-shelter", Err:0xd}
                Test:           TestValidOptions
--- FAIL: TestValidOptions (0.00s)
=== RUN   TestGetClientInformation
    test_setup.go:17: 
                Error Trace:    test_setup.go:17
                                                        api_test.go:83
                Error:          Expected nil, but got: &fs.PathError{Op:"mkdir", Path:"/homeless-shelter", Err:0xd}
                Test:           TestGetClientInformation
--- FAIL: TestGetClientInformation (0.00s)
=== RUN   TestNewClient
    test_setup.go:17: 
                Error Trace:    test_setup.go:17
                                                        client_test.go:17
                Error:          Expected nil, but got: &fs.PathError{Op:"mkdir", Path:"/homeless-shelter", Err:0xd}
                Test:           TestNewClient
--- FAIL: TestNewClient (0.00s)
```
