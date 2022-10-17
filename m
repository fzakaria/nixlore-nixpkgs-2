From: "Michael Francis" <michael@melenion.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remove whitespace
Date: Mon, 17 Oct 2022 14:17:16 +0000
Message-ID: <196427.patch.a7961cac8604@nixpkgs.nixlore.dev>
In-Reply-To: <196427@nixpkgs.nixlore.dev>
References: <196427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196427/commits/a7961cac86040c393ad5e3e6448ddb42b47c6d09
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rover/schema/schema.graphql | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/rover/schema/schema.graphql b/pkgs/development/tools/rover/schema/schema.graphql
index f45073b91eb0..b3594ecb2b7c 100644
--- a/pkgs/development/tools/rover/schema/schema.graphql
+++ b/pkgs/development/tools/rover/schema/schema.graphql
@@ -726,14 +726,14 @@ type GraphVariantMutation {
   """
   _Asynchronously_ kicks off operation checks for a proposed non-federated
   schema change against its associated graph.
-  
+
   Returns a `CheckRequestSuccess` object with a workflow ID that you can use
   to check status, or an error object if the checks workflow failed to start.
   """
   submitCheckSchemaAsync(input: CheckSchemaAsyncInput!): CheckRequestResult!
   """
   _Asynchronously_ kicks off composition and operation checks for a proposed subgraph schema change against its associated supergraph.
-  
+
   Returns a `CheckRequestSuccess` object with a workflow ID that you can use
   to check status, or an error object if the checks workflow failed to start.
   """
@@ -1556,7 +1556,7 @@ type Graph implements Identity {
   """
   Provides details of the graph variant with the provided `name`, if a variant
   with that name exists for this graph. Otherwise, returns null.
-  
+
    For a list of _all_ variants associated with a graph, use `Graph.variants` instead.
   """
   variant(name: String!): GraphVariant
@@ -1836,7 +1836,7 @@ type UserMutation {
   newKey(keyName: String!): UserApiKey!
   """
   If this user has no active user API keys, this creates one for the user.
-  
+
   If this user has at least one active user API key, this returns one of those keys at random and does _not_ create a new key.
   """
   provisionKey(keyName: String! = "add-a-name"): ApiKeyProvision
