From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-upstream: 0.1.11 -> 0.2.3
Date: Mon, 03 May 2021 22:37:37 +0000
Message-ID: <121630.c831578632@nixpkgs.nixlore.dev>
In-Reply-To: <121630@nixpkgs.nixlore.dev>
References: <121630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121630#issuecomment-831578632
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now cleared all my stale radicle data and setup the helper correctly.

When I try to create a project I get:
```
{
  "code": "ProjectCreationFailure",
  "source": {
    "code": "UnknownException",
    "details": {
      "name": "Error",
      "body": {
        "message": "child exited unsuccessfully",
        "variant": "TRANSPORT_ERROR"
      },
      "response": {}
    }
  }
}
```
Then whenever I switch to the Projects tab I get:
```
{
  "code": "UnhandledRejection",
  "details": {
    "name": "Error",
    "errors": [
      {
        "code": "unrecognized_keys",
        "keys": [
          "type"
        ],
        "path": [
          0
        ],
        "message": "Unrecognized key(s) in object: 'type'"
      },
      {
        "code": "invalid_type",
        "expected": "object",
        "received": "null",
        "path": [
          0,
          "stats"
        ],
        "message": "Expected object, received null"
      }
    ]
  }
}
```
