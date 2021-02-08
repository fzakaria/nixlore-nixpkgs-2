From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpie: 2.2.0 -> 2.4.0
Date: Mon, 08 Feb 2021 15:08:16 +0000
Message-ID: <112381.r585596154@nixpkgs.nixlore.dev>
In-Reply-To: <112381@nixpkgs.nixlore.dev>
References: <112381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112381#pullrequestreview-585596154
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/112381#issuecomment-775181375)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-112381]$ ./results/httpie/bin/http https://reqbin.com/echo/get/json
HTTP/1.1 200 OK
Accept-Ranges: bytes
CF-Cache-Status: HIT
CF-RAY: 61e6257d4aca375c-MXP
Cache-Control: max-age=31536000
Connection: keep-alive
Content-Length: 19
Content-Type: application/json
Date: Mon, 08 Feb 2021 14:47:32 GMT
Expect-CT: max-age=604800, report-uri="https://report-uri.cloudflare.com/cdn-cgi/beacon/expect-ct"
NEL: {"report_to":"cf-nel","max_age":604800}
Report-To: {"max_age":604800,"group":"cf-nel","endpoints":[{"url":"https:\/\/a.nel.cloudflare.com\/report?s=l%2FG68d8ocqngDlG5Mm4c%2Fm41yjAGmuKkJzWFUb0A%2BOLFd0y4NuqdD3XFCmJvA2BrEPKylP%2B88ravA6RmbaynQQdw289xeTZP0ul6"}]}
Server: cloudflare
Set-Cookie: __cfduid=d0d99c5ddf32e09e4e8b0c1acf3452f971612795652; expires=Wed, 10-Mar-21 14:47:32 GMT; path=/; domain=.reqbin.com; HttpOnly; SameSite=Lax; Secure
Vary: Accept-Encoding
cf-request-id: 0823b5c2490000375cffbcc000000001

{
    "success": "true"
}
[...]
```

Looks good to me functionwise.
